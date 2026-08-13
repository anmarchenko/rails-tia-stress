# frozen_string_literal: true

module WorkloadPaths
  class Path5100
    INDEX = 5100
    MODEL_OFFSETS = [65, 131, 105, 190, 99, 108, 52, 183, 159].freeze
    SALT = 24483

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
