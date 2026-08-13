# frozen_string_literal: true

module WorkloadPaths
  class Path4837
    INDEX = 4837
    MODEL_OFFSETS = [141, 114, 174, 138, 86, 39, 36, 178, 139, 126, 149].freeze
    SALT = 45061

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
