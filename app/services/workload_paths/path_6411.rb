# frozen_string_literal: true

module WorkloadPaths
  class Path6411
    INDEX = 6411
    MODEL_OFFSETS = [65, 190, 197, 82, 0, 95, 10, 168, 156, 8, 115, 161].freeze
    SALT = 77076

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
