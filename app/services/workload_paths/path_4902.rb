# frozen_string_literal: true

module WorkloadPaths
  class Path4902
    INDEX = 4902
    MODEL_OFFSETS = [101, 67, 180, 80, 157].freeze
    SALT = 95548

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
