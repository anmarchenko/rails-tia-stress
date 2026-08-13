# frozen_string_literal: true

module WorkloadPaths
  class Path2372
    INDEX = 2372
    MODEL_OFFSETS = [85, 48, 65, 171, 60, 159, 26, 24, 31, 123, 98].freeze
    SALT = 36540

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
