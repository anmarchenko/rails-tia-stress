# frozen_string_literal: true

module WorkloadPaths
  class Path2636
    INDEX = 2636
    MODEL_OFFSETS = [56, 167, 54, 25, 111, 68, 171, 35, 116].freeze
    SALT = 42291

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
