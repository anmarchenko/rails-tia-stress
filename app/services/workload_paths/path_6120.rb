# frozen_string_literal: true

module WorkloadPaths
  class Path6120
    INDEX = 6120
    MODEL_OFFSETS = [119, 147, 186, 188, 177, 48].freeze
    SALT = 57967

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
