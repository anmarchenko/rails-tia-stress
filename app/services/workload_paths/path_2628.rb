# frozen_string_literal: true

module WorkloadPaths
  class Path2628
    INDEX = 2628
    MODEL_OFFSETS = [55, 13, 123, 27, 116, 37, 122, 164, 74, 48, 125].freeze
    SALT = 18186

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
