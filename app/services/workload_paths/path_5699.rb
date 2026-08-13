# frozen_string_literal: true

module WorkloadPaths
  class Path5699
    INDEX = 5699
    MODEL_OFFSETS = [39, 36, 192, 127, 98, 196, 83, 80].freeze
    SALT = 74816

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
