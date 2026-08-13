# frozen_string_literal: true

module WorkloadPaths
  class Path2855
    INDEX = 2855
    MODEL_OFFSETS = [185, 174, 54, 152, 183, 170, 37, 76, 16, 49, 25, 132].freeze
    SALT = 62865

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
