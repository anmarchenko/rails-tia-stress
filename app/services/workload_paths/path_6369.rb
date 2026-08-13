# frozen_string_literal: true

module WorkloadPaths
  class Path6369
    INDEX = 6369
    MODEL_OFFSETS = [168, 173, 99, 178, 40, 130, 183, 171, 10, 138, 58, 8].freeze
    SALT = 14460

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
