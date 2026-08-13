# frozen_string_literal: true

module WorkloadPaths
  class Path0051
    INDEX = 51
    MODEL_OFFSETS = [168, 97, 199, 50, 49, 48, 5, 83, 103, 143].freeze
    SALT = 32588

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
