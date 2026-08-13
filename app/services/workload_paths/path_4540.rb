# frozen_string_literal: true

module WorkloadPaths
  class Path4540
    INDEX = 4540
    MODEL_OFFSETS = [134, 191, 94, 139, 175, 114, 198, 19].freeze
    SALT = 19324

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
