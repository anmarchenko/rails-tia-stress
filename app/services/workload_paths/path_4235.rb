# frozen_string_literal: true

module WorkloadPaths
  class Path4235
    INDEX = 4235
    MODEL_OFFSETS = [128, 42, 172, 34, 99, 188, 5].freeze
    SALT = 93209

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
