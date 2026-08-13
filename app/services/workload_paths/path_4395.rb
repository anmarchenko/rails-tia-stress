# frozen_string_literal: true

module WorkloadPaths
  class Path4395
    INDEX = 4395
    MODEL_OFFSETS = [33, 77, 51, 194, 143, 6, 150, 97, 123, 178, 149, 125].freeze
    SALT = 85341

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
