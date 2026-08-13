# frozen_string_literal: true

module WorkloadPaths
  class Path3147
    INDEX = 3147
    MODEL_OFFSETS = [9, 84, 181, 117, 90, 146, 198, 131, 52, 150].freeze
    SALT = 58525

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
