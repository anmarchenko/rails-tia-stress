# frozen_string_literal: true

module WorkloadPaths
  class Path6152
    INDEX = 6152
    MODEL_OFFSETS = [81, 80, 197, 48, 151, 29, 87, 119, 0].freeze
    SALT = 43266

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
