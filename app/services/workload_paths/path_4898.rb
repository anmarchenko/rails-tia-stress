# frozen_string_literal: true

module WorkloadPaths
  class Path4898
    INDEX = 4898
    MODEL_OFFSETS = [164, 128, 56, 165, 28, 32, 52, 97, 156, 57, 193, 149].freeze
    SALT = 48645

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
