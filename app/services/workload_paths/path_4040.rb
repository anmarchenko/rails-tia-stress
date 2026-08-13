# frozen_string_literal: true

module WorkloadPaths
  class Path4040
    INDEX = 4040
    MODEL_OFFSETS = [104, 95, 122, 38, 193, 116, 27, 2, 44, 125, 46, 39].freeze
    SALT = 57282

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
