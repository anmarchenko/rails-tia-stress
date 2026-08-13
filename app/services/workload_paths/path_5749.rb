# frozen_string_literal: true

module WorkloadPaths
  class Path5749
    INDEX = 5749
    MODEL_OFFSETS = [56, 148, 157, 119, 146, 76, 131, 152, 87, 40].freeze
    SALT = 52534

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
