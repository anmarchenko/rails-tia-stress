# frozen_string_literal: true

module WorkloadPaths
  class Path2586
    INDEX = 2586
    MODEL_OFFSETS = [160, 184, 154, 198, 49, 130, 36, 185, 39, 173, 191, 34].freeze
    SALT = 15401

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
