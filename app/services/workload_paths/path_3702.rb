# frozen_string_literal: true

module WorkloadPaths
  class Path3702
    INDEX = 3702
    MODEL_OFFSETS = [13, 84, 86, 87, 143, 165, 144, 157, 113, 101, 14].freeze
    SALT = 26680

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
