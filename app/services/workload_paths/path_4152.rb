# frozen_string_literal: true

module WorkloadPaths
  class Path4152
    INDEX = 4152
    MODEL_OFFSETS = [66, 9, 151, 116, 15, 29, 106].freeze
    SALT = 19770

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
