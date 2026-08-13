# frozen_string_literal: true

module WorkloadPaths
  class Path3422
    INDEX = 3422
    MODEL_OFFSETS = [126, 139, 155, 65, 41, 166, 23, 48, 12, 21].freeze
    SALT = 84316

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
