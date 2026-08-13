# frozen_string_literal: true

module WorkloadPaths
  class Path2682
    INDEX = 2682
    MODEL_OFFSETS = [161, 81, 145, 14, 153].freeze
    SALT = 59556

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
