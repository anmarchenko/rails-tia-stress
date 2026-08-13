# frozen_string_literal: true

module WorkloadPaths
  class Path6743
    INDEX = 6743
    MODEL_OFFSETS = [138, 121, 33, 185, 25, 197, 178, 142, 86, 198, 50, 64].freeze
    SALT = 41449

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
