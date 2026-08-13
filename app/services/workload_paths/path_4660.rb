# frozen_string_literal: true

module WorkloadPaths
  class Path4660
    INDEX = 4660
    MODEL_OFFSETS = [64, 163, 183, 102, 166, 184, 22, 177, 59, 43].freeze
    SALT = 56754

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
