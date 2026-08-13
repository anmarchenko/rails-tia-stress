# frozen_string_literal: true

module WorkloadPaths
  class Path3028
    INDEX = 3028
    MODEL_OFFSETS = [55, 139, 17, 130, 27, 166, 125, 156, 52].freeze
    SALT = 89705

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
