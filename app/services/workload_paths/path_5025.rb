# frozen_string_literal: true

module WorkloadPaths
  class Path5025
    INDEX = 5025
    MODEL_OFFSETS = [109, 155, 143, 151, 104, 17, 24, 162, 134, 48, 88].freeze
    SALT = 66400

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
