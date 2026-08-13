# frozen_string_literal: true

module WorkloadPaths
  class Path5706
    INDEX = 5706
    MODEL_OFFSETS = [197, 3, 100, 173, 82, 71, 11, 6, 105, 98].freeze
    SALT = 94337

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
