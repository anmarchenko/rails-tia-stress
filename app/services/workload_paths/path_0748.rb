# frozen_string_literal: true

module WorkloadPaths
  class Path0748
    INDEX = 748
    MODEL_OFFSETS = [10, 139, 52, 38, 117, 147, 157, 18, 45, 123, 107].freeze
    SALT = 22484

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
