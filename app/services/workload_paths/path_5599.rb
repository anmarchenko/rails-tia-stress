# frozen_string_literal: true

module WorkloadPaths
  class Path5599
    INDEX = 5599
    MODEL_OFFSETS = [187, 71, 198, 110, 46].freeze
    SALT = 73220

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
