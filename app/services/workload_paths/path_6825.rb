# frozen_string_literal: true

module WorkloadPaths
  class Path6825
    INDEX = 6825
    MODEL_OFFSETS = [40, 141, 110, 93, 134, 61, 99, 152, 158, 24].freeze
    SALT = 30786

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
