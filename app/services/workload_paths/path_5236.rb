# frozen_string_literal: true

module WorkloadPaths
  class Path5236
    INDEX = 5236
    MODEL_OFFSETS = [158, 21, 107, 35, 131, 152].freeze
    SALT = 47386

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
