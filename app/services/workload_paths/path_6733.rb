# frozen_string_literal: true

module WorkloadPaths
  class Path6733
    INDEX = 6733
    MODEL_OFFSETS = [132, 119, 186, 5, 87, 168, 118, 147].freeze
    SALT = 56310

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
