# frozen_string_literal: true

module WorkloadPaths
  class Path1684
    INDEX = 1684
    MODEL_OFFSETS = [119, 83, 113, 98].freeze
    SALT = 94344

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
