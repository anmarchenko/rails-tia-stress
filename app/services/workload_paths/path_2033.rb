# frozen_string_literal: true

module WorkloadPaths
  class Path2033
    INDEX = 2033
    MODEL_OFFSETS = [32, 84, 155, 1, 51, 143, 192, 196, 135, 190, 133].freeze
    SALT = 88868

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
