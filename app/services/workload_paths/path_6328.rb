# frozen_string_literal: true

module WorkloadPaths
  class Path6328
    INDEX = 6328
    MODEL_OFFSETS = [127, 18, 63, 143, 104, 42].freeze
    SALT = 95411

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
