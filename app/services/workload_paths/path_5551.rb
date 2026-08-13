# frozen_string_literal: true

module WorkloadPaths
  class Path5551
    INDEX = 5551
    MODEL_OFFSETS = [150, 190, 56, 38, 21, 94, 147, 121, 19].freeze
    SALT = 16370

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
