# frozen_string_literal: true

module WorkloadPaths
  class Path1200
    INDEX = 1200
    MODEL_OFFSETS = [137, 70, 95, 151, 156, 170, 199, 138, 36].freeze
    SALT = 46640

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
