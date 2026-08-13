# frozen_string_literal: true

module WorkloadPaths
  class Path5862
    INDEX = 5862
    MODEL_OFFSETS = [75, 153, 14, 61, 120, 190, 125, 131, 99, 122, 171].freeze
    SALT = 13474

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
