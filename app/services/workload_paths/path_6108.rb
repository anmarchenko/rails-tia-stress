# frozen_string_literal: true

module WorkloadPaths
  class Path6108
    INDEX = 6108
    MODEL_OFFSETS = [137, 65, 179, 198, 9, 107, 64].freeze
    SALT = 46035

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
