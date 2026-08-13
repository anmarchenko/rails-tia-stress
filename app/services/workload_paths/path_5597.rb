# frozen_string_literal: true

module WorkloadPaths
  class Path5597
    INDEX = 5597
    MODEL_OFFSETS = [6, 87, 125, 196, 153, 34, 152, 20, 66, 28, 50].freeze
    SALT = 94808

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
