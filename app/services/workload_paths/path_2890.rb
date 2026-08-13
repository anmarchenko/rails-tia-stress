# frozen_string_literal: true

module WorkloadPaths
  class Path2890
    INDEX = 2890
    MODEL_OFFSETS = [164, 89, 78, 109, 53, 0, 136, 169, 154, 103, 182, 45].freeze
    SALT = 24496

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
