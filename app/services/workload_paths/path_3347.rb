# frozen_string_literal: true

module WorkloadPaths
  class Path3347
    INDEX = 3347
    MODEL_OFFSETS = [173, 41, 192, 146, 109, 14, 87, 122, 6, 93, 52, 66].freeze
    SALT = 21195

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
