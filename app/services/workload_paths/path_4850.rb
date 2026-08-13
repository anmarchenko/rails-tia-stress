# frozen_string_literal: true

module WorkloadPaths
  class Path4850
    INDEX = 4850
    MODEL_OFFSETS = [49, 122, 164, 31, 39].freeze
    SALT = 72277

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
