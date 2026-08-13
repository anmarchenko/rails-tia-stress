# frozen_string_literal: true

module WorkloadPaths
  class Path2195
    INDEX = 2195
    MODEL_OFFSETS = [137, 79, 63, 139, 88, 163, 152, 136, 82, 194, 103, 156].freeze
    SALT = 48744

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
