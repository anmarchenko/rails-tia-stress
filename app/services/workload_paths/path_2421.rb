# frozen_string_literal: true

module WorkloadPaths
  class Path2421
    INDEX = 2421
    MODEL_OFFSETS = [158, 164, 184, 198, 21, 20, 53, 115].freeze
    SALT = 25294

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
