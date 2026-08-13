# frozen_string_literal: true

module WorkloadPaths
  class Path3910
    INDEX = 3910
    MODEL_OFFSETS = [136, 109, 25, 50, 27, 70, 169, 31, 105, 187].freeze
    SALT = 65703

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
