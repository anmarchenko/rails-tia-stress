# frozen_string_literal: true

module WorkloadPaths
  class Path4320
    INDEX = 4320
    MODEL_OFFSETS = [191, 119, 68, 46, 184, 189, 93, 44, 125].freeze
    SALT = 85146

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
