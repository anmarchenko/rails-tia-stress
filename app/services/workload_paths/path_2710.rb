# frozen_string_literal: true

module WorkloadPaths
  class Path2710
    INDEX = 2710
    MODEL_OFFSETS = [109, 14, 184, 152, 181, 97, 41, 25, 88, 124].freeze
    SALT = 59108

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
